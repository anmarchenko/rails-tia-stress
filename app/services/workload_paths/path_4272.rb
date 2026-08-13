# frozen_string_literal: true

module WorkloadPaths
  class Path4272
    INDEX = 4272
    MODEL_OFFSETS = [71, 43, 153, 197, 66, 160, 52].freeze
    SALT = 56323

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
