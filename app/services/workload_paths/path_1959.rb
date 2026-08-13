# frozen_string_literal: true

module WorkloadPaths
  class Path1959
    INDEX = 1959
    MODEL_OFFSETS = [90, 158, 128, 43, 103, 78, 117, 129, 178, 190].freeze
    SALT = 93759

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
