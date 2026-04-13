// Laserfiche  - Copyright(c) 2009-2013 Compulink Management Center, Inc.
using System;
using System.Collections.Generic;
using System.Text;
using Laserfiche.WebAccess.Common;
using Laserfiche.WebAccess.Common.Util;
using System.Linq;
using Laserfiche.RepositoryAccess;
using WebAccessServices.HttpHandlers;

namespace WebAccessCustomActions
{
    public class CustomActions
    {
        /// <summary>
        /// Generic function to call a custom action
        /// </summary>
        /// <param name="actionID">Identifier for the action to call.</param>
        /// <param name="args">Arguments from a javascript object.</param>
        /// <returns>String-indexed dictionary of serializable objects that will be converted into a javascript object.</returns>
        public static IDictionary<string, object> PerformAction(string actionID, IDictionary<string, object> args)
        {
            /*
             * Replace with code that branches to your custom actions using the actionID.
             */

            switch (actionID)
            {
                default:
                    return SampleAction(args); // placeholder action
            }            
        }

        /*
         * This is a sample action and can be removed.
         */
        private static IDictionary<string, object> SampleAction(IDictionary<string, object> args)
        {
            WARepository repo = ConnectionManager.GetLoggedInRepositoryHelper(null);

            string message = String.Format("You are currently logged into {0} as {1}.\nYou have provided the following arguments:\n",
                repo.Name, repo.Session.UserName);
            foreach (KeyValuePair<string, object> pair in args)
            {
                // For this sample we are assuming all the arguments are strings.
                message += String.Format("\n{0}:{1}", pair.Key, pair.Value.ToString());
            }
            IDictionary<string, object> returnValue = new Dictionary<string, object>();
            returnValue.Add("message", message);
            return returnValue;
        }
    }
}
