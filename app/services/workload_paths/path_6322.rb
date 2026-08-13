# frozen_string_literal: true

module WorkloadPaths
  class Path6322
    INDEX = 6322
    MODEL_OFFSETS = [123, 53, 164, 191, 5, 192, 103, 174, 73, 121, 0, 141].freeze
    SALT = 33120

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
