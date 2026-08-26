<div class="ppvenipak-pickup"
     data-has-server-list="{if $ppvenipak_terminals_by_city}1{else}0{/if}"
     data-ajax-url="{$ppvenipak_ajax_url}"
     data-country="{$ppvenipak_country_code}"
     data-postcode="{$ppvenipak_postcode|escape:'html':'UTF-8'}"
     data-carrier-id="{$ppvenipak_carrier_id}"
     data-i18n="{$ppvenipak_i18n|escape:'html':'UTF-8'}">

    {* Top toolbar — nearest-by-postcode only. Free-text filtering lives in
       the list search bar above the scrollable list, where it's right next
       to the rows being filtered. *}
    <div class="ppvenipak-pickup__toolbar"{if $ppvenipak_selected_terminal} style="display:none"{/if}>
        <div class="ppvenipak-pickup__nearest">
            <input type="text" class="ppvenipak-pickup__nearest-input js-ppvenipak-nearest-input"
                   value="{$ppvenipak_postcode|escape:'html':'UTF-8'}"
                   placeholder="{l s='Postcode' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}"
                   maxlength="12" />
            <button type="button" class="ppvenipak-pickup__nearest-btn js-ppvenipak-nearest-btn">
                {l s='Find nearest' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}
            </button>
            <span class="ppvenipak-pickup__nearest-status js-ppvenipak-nearest-status" aria-live="polite"></span>
        </div>
    </div>

    {* Selected terminal display *}
    <div class="ppvenipak-pickup__selected js-ppvenipak-selected" {if !$ppvenipak_selected_terminal}style="display:none"{/if}>
        <div class="ppvenipak-pickup__selected-icon">&#10003;</div>
        <div class="ppvenipak-pickup__selected-info">
            <strong class="js-ppvenipak-selected-name">{if $ppvenipak_selected_terminal}{$ppvenipak_selected_terminal.info.name}{/if}</strong>
            <span class="js-ppvenipak-selected-address">{if $ppvenipak_selected_terminal}{$ppvenipak_selected_terminal.info.address}, {$ppvenipak_selected_terminal.info.city}{/if}</span>
        </div>
        <button type="button" class="ppvenipak-pickup__change-btn js-ppvenipak-change">
            {l s='Change' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}
        </button>
    </div>

    {* Baseline picker: a real, server-rendered form control listing every
       pickup point. This is what makes the selector visible no matter what
       happens afterwards — blocked assets, a checkout that never runs our JS,
       an unreachable module route. checkout.js hides and disables it once the
       map + filterable list below have initialised. *}
    {if $ppvenipak_terminals_by_city}
        <div class="ppvenipak-pickup__basic js-ppvenipak-basic"{if $ppvenipak_selected_terminal} style="display:none"{/if}>
            <label class="ppvenipak-pickup__basic-label" for="ppvenipak-terminal-select">
                {l s='Select a pickup point' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}
            </label>
            <select id="ppvenipak-terminal-select"
                    name="ppvenipak_terminal_select"
                    class="ppvenipak-pickup__basic-select js-ppvenipak-basic-select">
                <option value="">{l s='Select a pickup point' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}</option>
                {foreach $ppvenipak_terminals_by_city as $city => $cityTerminals}
                    <optgroup label="{$city|escape:'html':'UTF-8'}">
                        {foreach $cityTerminals as $terminal}
                            <option value="{$terminal.terminal_id|escape:'html':'UTF-8'}"{if $ppvenipak_selected_terminal && $ppvenipak_selected_terminal.id == $terminal.terminal_id} selected="selected"{/if}>{if $terminal.display_name}{$terminal.display_name|escape:'html':'UTF-8'}{else}{$terminal.name|escape:'html':'UTF-8'}{/if}{if $terminal.address}, {$terminal.address|escape:'html':'UTF-8'}{/if}</option>
                        {/foreach}
                    </optgroup>
                {/foreach}
            </select>
        </div>
    {/if}

    {* Terminal payload for checkout.js — already resolved server-side, so the
       enhanced UI needs no AJAX round trip to draw itself. *}
    <script type="application/json" class="js-ppvenipak-terminals">{$ppvenipak_terminals_json nofilter}</script>

    {* Map container *}
    <div class="ppvenipak-pickup__map-container js-ppvenipak-map-wrap" {if $ppvenipak_selected_terminal}style="display:none"{/if}>
        <div id="ppvenipak-map" class="ppvenipak-pickup__map"></div>
    </div>

    {* Terminal list (below map) *}
    <div class="ppvenipak-pickup__list js-ppvenipak-list-wrap" {if $ppvenipak_selected_terminal}style="display:none"{/if}>
        <div class="ppvenipak-pickup__list-search">
            <input type="text" class="ppvenipak-pickup__list-search-input js-ppvenipak-list-search"
                   placeholder="{l s='Filter terminals — name, city or address' d='Modules.Ppvenipak.Shop' mod='ppvenipak'}" />
        </div>
        <div class="ppvenipak-pickup__list-items js-ppvenipak-list">
            {* Populated via JS *}
        </div>
    </div>

    {* Hidden input for validation *}
    <input type="hidden" name="ppvenipak_terminal_id" class="js-ppvenipak-terminal-id"
           value="{if $ppvenipak_selected_terminal}{$ppvenipak_selected_terminal.id}{/if}" />

    {* Error message area *}
    <div class="ppvenipak-pickup__error js-ppvenipak-error" style="display:none"></div>
</div>
