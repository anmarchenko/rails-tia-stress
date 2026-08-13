# frozen_string_literal: true

module WorkloadPaths
  class Path5948
    INDEX = 5948
    MODEL_OFFSETS = [52, 147, 101, 182, 148, 11, 68, 157].freeze
    SALT = 95497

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
