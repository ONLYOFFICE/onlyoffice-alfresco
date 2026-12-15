<#function flag key>
	<#return (settings[key]!"") == "true">
</#function>
{
	"url":"${(settings['url']!"")?json_string}",
	"security": {
		"key":"${(settings['security.key']!"")?json_string}"
	},
	"innerUrl":"${(settings['innerUrl']!"")?json_string}",
	"productInnerUrl":"${(settings['productInnerUrl']!"")?json_string}",
	"ignoreSSLCertificate":${flag('ignoreSSLCertificate')?c},
	"webpreview": ${webpreview?c},
	"customization": {
		"forcesave": ${flag('customization.forcesave')?c},
		"chat": ${flag('customization.chat')?c},
		"help": ${flag('customization.help')?c},
		"compactHeader": ${flag('customization.compactHeader')?c},
		"feedback": ${flag('customization.feedback')?c},
		"reviewDisplay":"${(settings['customization.review.reviewDisplay']!"")?json_string}"
	}
}
