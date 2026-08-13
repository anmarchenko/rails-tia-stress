# frozen_string_literal: true

module WorkloadPaths
  class Path4358
    INDEX = 4358
    MODEL_OFFSETS = [157, 76, 28, 80, 158, 72, 89, 124, 26].freeze
    SALT = 66091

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
