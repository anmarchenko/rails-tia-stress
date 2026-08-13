# frozen_string_literal: true

module WorkloadPaths
  class Path0932
    INDEX = 932
    MODEL_OFFSETS = [37, 38, 66, 190, 165, 103, 131, 88, 93].freeze
    SALT = 54244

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
