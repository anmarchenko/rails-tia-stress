# frozen_string_literal: true

module WorkloadPaths
  class Path6302
    INDEX = 6302
    MODEL_OFFSETS = [32, 168, 144, 160, 26, 45, 159, 189, 101, 94].freeze
    SALT = 73825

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
