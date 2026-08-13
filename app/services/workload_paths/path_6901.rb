# frozen_string_literal: true

module WorkloadPaths
  class Path6901
    INDEX = 6901
    MODEL_OFFSETS = [100, 24, 1, 0, 136, 86, 103, 130, 91, 46].freeze
    SALT = 90029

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
