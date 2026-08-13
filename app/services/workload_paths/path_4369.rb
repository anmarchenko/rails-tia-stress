# frozen_string_literal: true

module WorkloadPaths
  class Path4369
    INDEX = 4369
    MODEL_OFFSETS = [29, 168, 88, 41, 111, 72].freeze
    SALT = 15850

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
