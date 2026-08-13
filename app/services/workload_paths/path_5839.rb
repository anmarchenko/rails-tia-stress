# frozen_string_literal: true

module WorkloadPaths
  class Path5839
    INDEX = 5839
    MODEL_OFFSETS = [29, 184, 35, 168, 107, 38, 175, 137].freeze
    SALT = 70749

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
