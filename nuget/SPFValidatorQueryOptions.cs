using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.SPFValidator
{
    /// <summary>
    /// Query options for the SPF Validator API
    /// </summary>
    public class SPFValidatorQueryOptions
    {
        /// <summary>
        /// The domain to validate the SPF record for. Any DNS name works, including SPF include targets with an underscore label such as _spf.google.com
        /// </summary>
        [JsonProperty("domain")]
        public string Domain { get; set; }
    }
}
