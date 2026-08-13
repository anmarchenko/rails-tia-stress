# frozen_string_literal: true

module WorkloadPaths
  class Path5956
    INDEX = 5956
    MODEL_OFFSETS = [46, 130, 20, 61, 155, 47, 95, 121, 179, 160, 36].freeze
    SALT = 51658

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
