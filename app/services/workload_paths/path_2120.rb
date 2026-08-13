# frozen_string_literal: true

module WorkloadPaths
  class Path2120
    INDEX = 2120
    MODEL_OFFSETS = [113, 112, 45, 75, 119, 10, 114, 34, 129, 69, 199].freeze
    SALT = 82469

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
