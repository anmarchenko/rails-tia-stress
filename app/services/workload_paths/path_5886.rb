# frozen_string_literal: true

module WorkloadPaths
  class Path5886
    INDEX = 5886
    MODEL_OFFSETS = [85, 195, 142, 106, 59, 119, 159, 166, 26, 66, 102, 73].freeze
    SALT = 72272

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
