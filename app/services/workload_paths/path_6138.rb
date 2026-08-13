# frozen_string_literal: true

module WorkloadPaths
  class Path6138
    INDEX = 6138
    MODEL_OFFSETS = [94, 87, 29, 38, 137, 196, 85].freeze
    SALT = 46881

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
