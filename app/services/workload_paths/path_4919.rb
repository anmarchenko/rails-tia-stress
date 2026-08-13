# frozen_string_literal: true

module WorkloadPaths
  class Path4919
    INDEX = 4919
    MODEL_OFFSETS = [123, 141, 128, 10, 41, 23, 46, 84, 157, 118, 194, 26].freeze
    SALT = 87589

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
