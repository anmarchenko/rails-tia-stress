# frozen_string_literal: true

module WorkloadPaths
  class Path5035
    INDEX = 5035
    MODEL_OFFSETS = [94, 74, 107, 116, 43, 181, 180, 89, 34].freeze
    SALT = 99143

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
