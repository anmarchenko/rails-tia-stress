# frozen_string_literal: true

module WorkloadPaths
  class Path3009
    INDEX = 3009
    MODEL_OFFSETS = [54, 152, 55, 176, 74, 8, 83, 159, 114, 103, 151, 136].freeze
    SALT = 52745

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
