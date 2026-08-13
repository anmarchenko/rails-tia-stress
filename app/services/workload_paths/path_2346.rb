# frozen_string_literal: true

module WorkloadPaths
  class Path2346
    INDEX = 2346
    MODEL_OFFSETS = [178, 176, 145, 123, 63, 26, 119, 141, 159].freeze
    SALT = 89178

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
