# frozen_string_literal: true

module WorkloadPaths
  class Path6073
    INDEX = 6073
    MODEL_OFFSETS = [148, 137, 99, 72, 12, 122, 2].freeze
    SALT = 64886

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
