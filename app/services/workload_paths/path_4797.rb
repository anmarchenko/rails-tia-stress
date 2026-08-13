# frozen_string_literal: true

module WorkloadPaths
  class Path4797
    INDEX = 4797
    MODEL_OFFSETS = [196, 42, 61, 108, 123, 37, 28].freeze
    SALT = 13796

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
