# frozen_string_literal: true

module WorkloadPaths
  class Path5518
    INDEX = 5518
    MODEL_OFFSETS = [90, 89, 117].freeze
    SALT = 42703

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
