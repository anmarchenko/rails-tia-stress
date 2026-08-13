# frozen_string_literal: true

module WorkloadPaths
  class Path2168
    INDEX = 2168
    MODEL_OFFSETS = [35, 91, 154, 63, 113, 186, 167, 127, 26, 159, 72, 188].freeze
    SALT = 43248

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
