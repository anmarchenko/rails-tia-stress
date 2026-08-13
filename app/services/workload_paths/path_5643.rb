# frozen_string_literal: true

module WorkloadPaths
  class Path5643
    INDEX = 5643
    MODEL_OFFSETS = [42, 122, 58, 20, 117, 4, 22, 158].freeze
    SALT = 15130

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
