# frozen_string_literal: true

module WorkloadPaths
  class Path1718
    INDEX = 1718
    MODEL_OFFSETS = [197, 50, 117, 104, 27, 156, 178, 154, 198, 130, 145].freeze
    SALT = 92524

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
