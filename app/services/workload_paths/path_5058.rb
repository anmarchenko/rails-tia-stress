# frozen_string_literal: true

module WorkloadPaths
  class Path5058
    INDEX = 5058
    MODEL_OFFSETS = [179, 149, 57, 168, 92, 26, 130, 31, 89, 112, 141, 175].freeze
    SALT = 73438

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
