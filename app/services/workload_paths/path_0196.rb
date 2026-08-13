# frozen_string_literal: true

module WorkloadPaths
  class Path0196
    INDEX = 196
    MODEL_OFFSETS = [195, 169, 72, 35, 122, 194, 2, 192, 32].freeze
    SALT = 50054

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
