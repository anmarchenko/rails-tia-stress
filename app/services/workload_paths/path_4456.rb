# frozen_string_literal: true

module WorkloadPaths
  class Path4456
    INDEX = 4456
    MODEL_OFFSETS = [2, 137, 51, 67, 72, 152, 158, 26, 115, 55].freeze
    SALT = 55685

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
