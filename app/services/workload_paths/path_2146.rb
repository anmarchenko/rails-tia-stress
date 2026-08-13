# frozen_string_literal: true

module WorkloadPaths
  class Path2146
    INDEX = 2146
    MODEL_OFFSETS = [38, 2, 121, 54, 146, 184, 145, 128, 3].freeze
    SALT = 94323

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
