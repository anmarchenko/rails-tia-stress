# frozen_string_literal: true

module WorkloadPaths
  class Path0099
    INDEX = 99
    MODEL_OFFSETS = [176, 73, 33, 110, 70, 98, 102, 92, 11, 160, 130].freeze
    SALT = 73730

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
