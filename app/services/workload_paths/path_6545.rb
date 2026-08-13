# frozen_string_literal: true

module WorkloadPaths
  class Path6545
    INDEX = 6545
    MODEL_OFFSETS = [171, 144, 145, 108, 189, 109, 41, 58, 197, 94, 184, 59].freeze
    SALT = 83408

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
