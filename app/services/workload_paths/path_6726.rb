# frozen_string_literal: true

module WorkloadPaths
  class Path6726
    INDEX = 6726
    MODEL_OFFSETS = [93, 195, 70, 56, 160, 125].freeze
    SALT = 27814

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
