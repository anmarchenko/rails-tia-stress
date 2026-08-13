# frozen_string_literal: true

module WorkloadPaths
  class Path4918
    INDEX = 4918
    MODEL_OFFSETS = [37, 123, 117, 188, 83, 171, 1, 101, 173, 93].freeze
    SALT = 25195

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
