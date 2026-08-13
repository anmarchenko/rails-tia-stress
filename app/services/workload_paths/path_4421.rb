# frozen_string_literal: true

module WorkloadPaths
  class Path4421
    INDEX = 4421
    MODEL_OFFSETS = [198, 83, 20, 175, 1, 187, 119, 97, 178, 124].freeze
    SALT = 92725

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
