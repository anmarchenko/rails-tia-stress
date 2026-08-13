# frozen_string_literal: true

module WorkloadPaths
  class Path3828
    INDEX = 3828
    MODEL_OFFSETS = [69, 39, 26, 196, 166, 27, 131, 147, 68, 109, 101, 193].freeze
    SALT = 76712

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
