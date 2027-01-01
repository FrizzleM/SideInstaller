use crate::dev::{
    app_ids::AppId,
    developer_session::DeveloperSession,
    device_type::{DeveloperDeviceType, dev_url},
    normalize_app_names,
    teams::DeveloperTeam,
};
use plist::Value;
use plist_macro::plist;
use rootcause::prelude::*;
use serde::Deserialize;
use tracing::{info, warn};

#[derive(Debug, Clone, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct AppGroup {
    pub name: Option<String>,
    pub identifier: String,
    pub application_group: String,
}

#[async_trait::async_trait]
pub trait AppGroupsApi {
    fn developer_session(&mut self) -> &mut DeveloperSession;

    async fn list_app_groups(
        &mut self,
        team: &DeveloperTeam,
        device_type: impl Into<Option<DeveloperDeviceType>> + Send,
    ) -> Result<Vec<AppGroup>, Report> {
        let body = plist!(dict {
            "teamId": &team.team_id,
        });

        let app_groups: Vec<AppGroup> = self
            .developer_session()
            .send_dev_request(
                &dev_url("listApplicationGroups", device_type),
                body,
                "applicationGroupList",
            )
            .await
            .context("Failed to list developer app groups")?;

        Ok(app_groups)
    }

    async fn add_app_group(
        &mut self,
        team: &DeveloperTeam,
        name: &str,
        identifier: &str,
        device_type: impl Into<Option<DeveloperDeviceType>> + Send,
    ) -> Result<AppGroup, Report> {
        let body = plist!(dict {
            "teamId": &team.team_id,
            "name": normalize_app_names(name),
            "identifier": identifier,
        });

        let app_group: AppGroup = self
            .developer_session()
            .send_dev_request(
                &dev_url("addApplicationGroup", device_type),
                body,
                "applicationGroup",
            )
            .await
            .context("Failed to add developer app group")?;

        Ok(app_group)
    }

    /// Lets `app_id` use `app_groups`: these, in place of the ones it had, so
    /// all of them go in one request.
    async fn assign_app_groups(
        &mut self,
        team: &DeveloperTeam,
        app_groups: &[AppGroup],
        app_id: &AppId,
        device_type: impl Into<Option<DeveloperDeviceType>> + Send,
    ) -> Result<(), Report> {
        let groups: Vec<Value> = app_groups
            .iter()
            .map(|group| Value::String(group.application_group.clone()))
            .collect();
        let mut body = plist!(dict {
            "teamId": &team.team_id,
            "appIdId": &app_id.app_id_id,
        });
        body.insert("applicationGroups".to_string(), Value::Array(groups));

        self.developer_session()
            .send_dev_request_no_response(
                &dev_url("assignApplicationGroupToAppId", device_type),
                body,
            )
            .await
            .context("Failed to assign developer app groups")?;

        Ok(())
    }

    /// The team's app groups `identifiers`, in their order, those it doesn't
    /// have yet registered as `name`. The first has to be there; one of the
    /// others Apple refuses is left out, with a line in the log.
    async fn ensure_app_groups(
        &mut self,
        team: &DeveloperTeam,
        name: &str,
        identifiers: &[String],
        device_type: impl Into<Option<DeveloperDeviceType>> + Send,
    ) -> Result<Vec<AppGroup>, Report> {
        let device_type = device_type.into();
        let listed = self.list_app_groups(team, device_type).await?;
        let mut groups = Vec::with_capacity(identifiers.len());
        for (index, identifier) in identifiers.iter().enumerate() {
            if let Some(group) = listed.iter().find(|g| &g.identifier == identifier) {
                groups.push(group.clone());
                continue;
            }
            info!("Adding the app group {identifier}");
            match self.add_app_group(team, name, identifier, device_type).await {
                Ok(group) => groups.push(group),
                Err(e) if index > 0 => warn!("Apple refused the app group {identifier}, left out: {e}"),
                Err(e) => return Err(e),
            }
        }
        Ok(groups)
    }
}

impl AppGroupsApi for DeveloperSession {
    fn developer_session(&mut self) -> &mut DeveloperSession {
        self
    }
}
