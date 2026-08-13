# frozen_string_literal: true

module WorkloadPaths
  class Path6443
    INDEX = 6443
    MODEL_OFFSETS = [21, 99, 197, 42, 118, 51, 37, 48].freeze
    SALT = 41410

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
