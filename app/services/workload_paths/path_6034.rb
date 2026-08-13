# frozen_string_literal: true

module WorkloadPaths
  class Path6034
    INDEX = 6034
    MODEL_OFFSETS = [165, 33, 10, 70, 108, 137, 167, 94, 81, 40, 164, 46].freeze
    SALT = 38764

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
