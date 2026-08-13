# frozen_string_literal: true

module WorkloadPaths
  class Path3647
    INDEX = 3647
    MODEL_OFFSETS = [182, 20, 151, 30, 46, 196].freeze
    SALT = 91753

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
