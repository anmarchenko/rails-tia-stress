# frozen_string_literal: true

module WorkloadPaths
  class Path5008
    INDEX = 5008
    MODEL_OFFSETS = [112, 73, 100, 164, 145, 52, 7, 190, 148, 127].freeze
    SALT = 77545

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
