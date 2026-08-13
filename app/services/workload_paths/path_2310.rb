# frozen_string_literal: true

module WorkloadPaths
  class Path2310
    INDEX = 2310
    MODEL_OFFSETS = [57, 109, 149, 95].freeze
    SALT = 73880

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
