//
//  ViewController.swift
//  Student_TableView_Assingment
//
//  Created by Mac on 31/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var studentTableView: UITableView!
    
    var batch = [Students(studentName: "Het"),
                 Students(studentName: "Saurabh"),
                 Students(studentName: "Gaurav"),
                 Students(studentName: "Mihir"),
                 Students(studentName: "Sejal"),
                 Students(studentName: "Anushka"),
                 Students(studentName: "Akshay"),
                 Students(studentName: "Shrikrishna"),
                 Students(studentName: "Suchita"),]
    override func viewDidLoad() {
        super.viewDidLoad()
        
        initiateTable()
    }
    
    func initiateTable(){
        studentTableView.delegate = self
        studentTableView.dataSource = self
    }
    
    func randomColor() -> UIColor {
        return UIColor(
            red: CGFloat.random(in: 0...1),
            green: CGFloat.random(in: 0...1),
            blue: CGFloat.random(in: 0...1),
            alpha: 1.0
        )
    }
}

extension ViewController : UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 18
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = self.studentTableView.dequeueReusableCell(withIdentifier: "StudentTableViewCell", for: indexPath)
        
        cell.textLabel?.text = batch[indexPath.row].studentName
        
        cell.backgroundColor = randomColor()
        return cell
    }
}

extension ViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        return .delete
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete{
            studentTableView.beginUpdates()
            batch.remove(at: indexPath.row)
            studentTableView.deleteRows(at: [indexPath], with: .fade)
            studentTableView.endUpdates()
        }
    }
}
