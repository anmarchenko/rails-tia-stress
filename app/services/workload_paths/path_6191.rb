# frozen_string_literal: true

module WorkloadPaths
  class Path6191
    INDEX = 6191
    MODEL_OFFSETS = [190, 127, 75, 71, 81, 147, 30, 124, 78].freeze
    SALT = 16381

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
