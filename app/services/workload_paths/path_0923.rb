# frozen_string_literal: true

module WorkloadPaths
  class Path0923
    INDEX = 923
    MODEL_OFFSETS = [44, 144, 41, 182, 131, 122].freeze
    SALT = 70361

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
