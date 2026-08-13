# frozen_string_literal: true

module WorkloadPaths
  class Path4619
    INDEX = 4619
    MODEL_OFFSETS = [113, 119, 139, 75, 121, 198, 181, 74, 18, 22].freeze
    SALT = 85867

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
