# frozen_string_literal: true

module WorkloadPaths
  class Path1157
    INDEX = 1157
    MODEL_OFFSETS = [29, 32, 23, 156, 188, 148, 60, 171].freeze
    SALT = 64182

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
