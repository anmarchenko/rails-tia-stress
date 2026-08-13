# frozen_string_literal: true

module WorkloadPaths
  class Path0188
    INDEX = 188
    MODEL_OFFSETS = [198, 30, 174, 19, 78, 74, 67, 132, 187, 52, 88, 97].freeze
    SALT = 15234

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
