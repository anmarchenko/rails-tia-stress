# frozen_string_literal: true

module WorkloadPaths
  class Path2962
    INDEX = 2962
    MODEL_OFFSETS = [109, 82, 26, 167, 55, 85, 142, 87, 83, 161, 164, 114].freeze
    SALT = 72737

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
