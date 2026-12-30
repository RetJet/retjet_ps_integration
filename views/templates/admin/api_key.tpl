{*
 * RetJet - PrestaShop Integration Module
 *
 * @author    RetJet
 * @copyright Copyright (c) RetJet
 *
 * https://www.retjet.com
 *}

{if isset($confirmations) && $confirmations}
    <div class="alert alert-success">
        {foreach from=$confirmations item=msg}
            <p>{$msg|escape:'htmlall':'UTF-8'}</p>
        {/foreach}
    </div>
{/if}

{if isset($errors) && $errors}
    <div class="alert alert-danger">
        {foreach from=$errors item=msg}
            <p>{$msg|escape:'htmlall':'UTF-8'}</p>
        {/foreach}
    </div>
{/if}

<div class="panel" id="fieldset_0">
    <div class="panel-heading">
        <i class="icon-cogs"></i>{l s='API Key Management' d='Modules.RetJetIntegration.Admin'}
    </div>

    <div class="form-wrapper panel-body">
        <div class="form-group">
        {if $api_key}
            <div class="row">
                <label class="control-label col-lg-4 text-right">
                    {l s='Your API Key:' d='Modules.RetJetIntegration.Admin'}
                </label>

                <div class="col-lg-8">
                    <input type="text" class="form-control" value="{$api_key|escape:'htmlall':'UTF-8'}" readonly="readonly" onfocus="this.select();" />

                    <p class="help-block">
                        {l s='API Key used for RetJet integration.' d='Modules.RetJetIntegration.Admin'}
                    </p>
                </div>
            </div>

            <div class="row">
                <label class="control-label col-lg-4 text-right">
                    {l s='Integrate Your Store with RetJet:' d='Modules.RetJetIntegration.Admin'}
                </label>

                <div class="col-lg-8">
                    <a href="{$integration_url|escape:'htmlall':'UTF-8'}" target="_blank">
                        <button type="button" class="btn btn-primary">
                            <i class="icon-link"></i> {l s='Start integration' d='Modules.RetJetIntegration.Admin'}
                        </button>
                    </a>

                    <p class="help-block">
                        {l s='Opens the RetJet panel with the shop data filled in. Copy the API key above and paste it there.' d='Modules.RetJetIntegration.Admin'}
                    </p>
                </div>
            </div>
        {else}
            <div class="row">
                <label class="control-label col-lg-4 text-right">
                    {l s='No API key found.' d='Modules.RetJetIntegration.Admin'}
                </label>

                <div class="col-lg-8">
                    <form method="post" action="{$form_action|escape:'htmlall':'UTF-8'}">
                        <input type="hidden" name="generate_api_key" value="1">
                        <button type="submit" class="btn btn-default">
                            <i class="icon-refresh"></i> {l s='Generate' d='Admin.Actions'}
                        </button>
                    </form>

                    <p class="help-block">
                        {l s='Generate API Key to use in setup integration.' d='Modules.RetJetIntegration.Admin'}
                    </p>
                </div>
            </div>
        {/if}
        </div>
    </div><!-- /.form-wrapper -->

    <div class="panel-footer">
        {if $api_key}
            <form id="delete-api-key-form" method="post" action="{$form_action|escape:'htmlall':'UTF-8'}" onsubmit="return confirm('Are you sure you want to delete the API key?');">
                <input type="hidden" name="delete_api_key" value="1">
                <button type="submit" class="btn btn-danger pull-right">
                    <i class="icon-trash"></i> {l s='Delete' d='Admin.Actions'}
                </button>
            </form>
        {/if}
    </div>
</div>