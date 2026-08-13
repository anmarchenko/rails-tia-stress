# frozen_string_literal: true

module WorkloadPaths
  class Path4523
    INDEX = 4523
    MODEL_OFFSETS = [77, 44, 122, 163, 43, 7, 187, 192].freeze
    SALT = 62137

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
