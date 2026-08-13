# frozen_string_literal: true

module WorkloadPaths
  class Path1036
    INDEX = 1036
    MODEL_OFFSETS = [77, 35, 102, 51, 113, 70, 58].freeze
    SALT = 18678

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
