//
//  Company.swift
//  DataManagerApp
//
//  Created by Shamkhal Guliyev on 10.12.25.
//

import Foundation

struct Company: Codable {
    let companyName: String?
    let departments: [Department]?
}

struct Department: Codable {
    let departmentName: String?
    let head: DepartmentHead?
    let employees: [Employees]?
}

struct DepartmentHead: Codable {
    let firstName: String?
}

struct Employees: Codable {
    let project: [Project]?
    let skills: [String]?
}

struct Project: Codable {
    let projectName: String?
    let status: String?
}
