# frozen_string_literal: true

module WorkloadPaths
  class Path3354
    INDEX = 3354
    MODEL_OFFSETS = [189, 42, 153, 191, 136, 18].freeze
    SALT = 45476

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
