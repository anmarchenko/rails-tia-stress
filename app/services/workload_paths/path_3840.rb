# frozen_string_literal: true

module WorkloadPaths
  class Path3840
    INDEX = 3840
    MODEL_OFFSETS = [69, 97, 90, 123, 93, 130, 39].freeze
    SALT = 53722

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
