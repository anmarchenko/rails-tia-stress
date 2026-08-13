# frozen_string_literal: true

module WorkloadPaths
  class Path6327
    INDEX = 6327
    MODEL_OFFSETS = [119, 73, 176, 144, 140, 168, 109, 126].freeze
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
